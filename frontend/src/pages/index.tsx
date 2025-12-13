import React from "react";
import UserInterface from "../components/UserInterface";

const Home: React.FC = () => {
    return (
        // <div className="flex flex-col items-center justify-center min-h-screen py-2">
        //     <h1 className="text-4xl font-bold mb-8">Full Stack Go Application</h1>
        //     <UserInterface backendName="go" />
        // </div>
        <main className="flex flex-wrap justify-center items-start min-h-screen bg-gray-100">

            <div className="m-4">
              <UserInterface backendName="go" />
            </div>
        </main>
    );
};

export default Home;